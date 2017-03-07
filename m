From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service tries to run even for DISPLAY-less users
Date: Tue, 07 Mar 2017 23:03:28 +0000
Message-ID: <17858.c284889545@nixpkgs.nixlore.dev>
In-Reply-To: <17858@nixpkgs.nixlore.dev>
References: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858#issuecomment-284889545
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Also it's not really clear how to manage user services on NixOS: which services in the configuration are system-wise or per-user, which ones autostart... It seems they are only briefly mentioned in the manual under the Emacs section.

#17858, #22670, #22671, #23363, #23491
