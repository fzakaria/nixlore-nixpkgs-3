From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-open5 outputs an error
Date: Thu, 15 Feb 2018 16:46:40 +0000
Message-ID: <34964.c365988059@nixpkgs.nixlore.dev>
In-Reply-To: <34964@nixpkgs.nixlore.dev>
References: <34964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34964#issuecomment-365988059
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a safe way to switch between stable and unstable, because configuration files might be overwritten in non-compatible ways (I wouldn't be able to switch back to stable). 

I am also not sure whether it's easy to write a script that backs up *all* KDE related configuration and allows for a restore. 

Perhaps it could be tested in a VM, but I don't have that setup either (for NixOS at least).
