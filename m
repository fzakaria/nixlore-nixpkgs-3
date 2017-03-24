From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Compute Engine image fails to fetch SSH keys
Date: Fri, 24 Mar 2017 05:50:18 +0000
Message-ID: <24273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24273
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I've successfully built and booted the NixOS image for Google
Compute Engine, its systemd service `fetch-ssh-keys.service`, which is
part of the boot process, fails to fetch the SSH keys provided by the
Google Compute Engine environment, preventing me from accessing the
virtual machine via SSH.

The service's error messages are to be found at the end of this boot
log: <https://gist.github.com/8573/78c3c1916049dc89402c79e6f110b756>.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24273
