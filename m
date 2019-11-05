From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 OpenJDK8: wrong setup for /lib/openjdk/jre/lib/cmm directory causes NullPointerException from ICC_Profile
Date: Tue, 05 Nov 2019 15:05:32 +0000
Message-ID: <72832.c549863020@nixpkgs.nixlore.dev>
In-Reply-To: <72832@nixpkgs.nixlore.dev>
References: <72832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72832#issuecomment-549863020
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the profile files handling was dropped in https://github.com/NixOS/nixpkgs/pull/65247/files#diff-85711e3c2edf6bf5c640a4fe1904daa5L176.
@lopsided98 , was there a particular reason to drop it? Can it be restored safely?
