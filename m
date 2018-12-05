From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service doesn't restart on resume
Date: Wed, 05 Dec 2018 19:04:05 +0000
Message-ID: <51582.c444603247@nixpkgs.nixlore.dev>
In-Reply-To: <51582@nixpkgs.nixlore.dev>
References: <51582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51582#issuecomment-444603247
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I don't know if we need to. We certainly don't want it to *stop* after a suspend/resume. I suspect it _might_ be beneficial to restart it after a resume so it reassociates/repairs faster, but I don't know if that would happen in practice.
