From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 05:56:05 +0000
Message-ID: <65480.c523759881@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#issuecomment-523759881
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Martchus I haven't read thoroughly the whole discussion you've had there at https://github.com/Martchus/syncthingtray/issues/37 but [we've had an issue with Darwin when packaging `cpp-utilities`](https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301861679).

As `cpp-utilities` is a dependency of `syncthingtray`, I guess this package doesn't yet support Darwin as well. I don't have a Mac to test this and since I'm the first NixOS user now interested in this package I guess I won't be the person to fix our support for this platform.
