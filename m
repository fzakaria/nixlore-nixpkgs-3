From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Sun, 01 Dec 2024 02:34:14 +0000
Message-ID: <81418.c2509533418@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2509533418
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd assume the package sets 95% overlap between kali and blackarch/parrot.

Parrot and BlackArch both have ffuf in their repositories, which is why I mentioned it. Also, [you're wrong about Kali not having it in theirs](https://www.kali.org/tools/ffuf/). The complete overlooking of tools like ffuf along with [Evil-WinRM](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ev/evil-winrm/package.nix) (which is [in the Kali repos too](https://www.kali.org/tools/evil-winrm/) by the way despite not showing up on this tracker) and others leads me to believe that this is based on an outdated Kali tooling list from years ago that hasn't been updated to get with the times.

Also need to see [Havoc](https://www.kali.org/tools/havoc/) on this tracker so I can close #352041, speaking of getting with the times.
