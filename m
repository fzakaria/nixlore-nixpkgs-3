From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 21 Nov 2023 12:23:12 +0000
Message-ID: <9415.c1820824736@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1820824736
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't figure out what the actually issue is
it seems it's at least partially due to what GPU is being used being an impurity
and for some reason we can't fall back on the system GL?

can someone state what the issue is?
