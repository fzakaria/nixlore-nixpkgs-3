From: "johnnyangle" <johnnyangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot download atlas3.9.67.tar.bz2 from any mirror
Date: Mon, 04 Feb 2013 21:06:52 +0000
Message-ID: <297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297
X-GitHub-Login: johnnyangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Trying to use nix-1.3 to install octave-3.6.2 from source to local user account on an 64-bit Red Hat workstation. Dies with failed attempt to build atlas-3.9.67. I'll paste in the whole log file if requested, but this is the gist of it:

trying http://prdownloads.sourceforge.net/math-atlas/atlas3.9.67.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

...tries multiple other mirrors...

error: cannot download atlas3.9.67.tar.bz2 from any mirror

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297
