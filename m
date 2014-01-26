From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libmspack does not download
Date: Sun, 26 Jan 2014 02:12:50 +0000
Message-ID: <1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1598
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Receive the following error message when trying to upgrade nixos

building path(s) `/nix/store/56yrqw8j5gyhhbil41gqi82vl8j7mqs2-libmspack-0.4alpha.tar.gz'

trying http://www.cabextract.org.uk/libmspack/libmspack-0.4alpha.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 406 Not Acceptable
error: cannot download libmspack-0.4alpha.tar.gz from any mirror
builder for `/nix/store/ssm54fggi18lx6fs2vfdq30l57rzk512-libmspack-0.4alpha.tar.gz.drv' failed with exit code 1

Curl fails to download this file, but wget succeeds. What do I do with libmspack once I have downloaded it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1598
