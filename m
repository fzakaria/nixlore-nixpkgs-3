From: "tera-torn" <tera-torn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd root - installs password hash into world-readable /etc/passwd
Date: Wed, 17 Feb 2016 23:01:59 +0000
Message-ID: <13079.c185449309@nixpkgs.nixlore.dev>
In-Reply-To: <13079@nixpkgs.nixlore.dev>
References: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079#issuecomment-185449309
X-GitHub-Login: tera-torn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hash stored in a world-readable file, /etc/passwd

Ive since been corrected, and I understand that this is just how linux works, in that if you remove the 'x' from the password file in /etc/passwd you get this behvaior. I think it's horribly wrong and an easy mistake to make. I would like to request this behavior be deprecated (nobody actually cares about this backward-compatibility functionality anymore do they?)

/etc/passwd should not be this easy to screw up.
