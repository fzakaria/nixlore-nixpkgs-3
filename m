From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: google-compute-engine OSLogin
Date: Sat, 03 Nov 2018 16:06:25 +0000
Message-ID: <49696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49696
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Cloud added a new method to seed the machine with SSH keys called OSLogin. It would be nice if NixOS was able to support this, it makes the "SSH" button on the Cloud Console much faster.

See https://github.com/GoogleCloudPlatform/compute-image-packages/tree/master/google_compute_engine_oslogin

I intend to work on this soon-ish and this is my issue to track it

/cc @rickynils @srhb

See also:
* https://github.com/NixOS/nixpkgs/issues/24273
* https://github.com/NixOS/nixpkgs/issues/6991

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49696
