From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update scripts
Date: Sat, 03 Mar 2018 08:19:49 +0000
Message-ID: <36233.c370129840@nixpkgs.nixlore.dev>
In-Reply-To: <36233@nixpkgs.nixlore.dev>
References: <36233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36233#issuecomment-370129840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just check for release on the GitHub [releases](https://github.com/lihaoyi/Ammonite/releases)? [This](https://github.com/NixOS/nixpkgs/pull/33086/commits/cc1d6fcbcb83608f7a1c86c103e55bb1728c1ad6#diff-720cd524d3678af0974a3d2111d3234b) is how GNOME does it (FTP server instead of GitHub).

I think there was some talk about `fetchFromGitHub` having built-in `updateScript` but I am not sure if it ever got implemented.

Edit: See https://github.com/NixOS/nixpkgs/issues/33848
