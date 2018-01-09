From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add "dm-snapshot" to kernelModules?
Date: Tue, 09 Jan 2018 17:24:06 +0000
Message-ID: <33646.c356353851@nixpkgs.nixlore.dev>
In-Reply-To: <33646@nixpkgs.nixlore.dev>
References: <33646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33646#issuecomment-356353851
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps ```boot.initrd.kernelModules = [ "dm-snapshot" ]```? (UPDATE: Yes, that's it.)
