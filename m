From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Thu, 05 Nov 2020 09:48:26 +0000
Message-ID: <83080.c722266855@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-722266855
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't require graalvm8 any longer. With #99631 we've got graalvm8 and graalvm11 and the main application I use that require graalvm, are babashka and clj-kondo and they both basically require graalvm11 by now.

I will close it for now. Please reply if someone wants me to re-open this.
