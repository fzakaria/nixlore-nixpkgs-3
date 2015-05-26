From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't reconnect to machine after hibernation in a test
Date: Tue, 26 May 2015 11:23:37 +0000
Message-ID: <8005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8005
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #6679. I've tried to write a test to check if hibernation works in NixOS. However, there's a problem: after hibernation and (successful) resume, I can't reconnect to the virtual machine from the testing script, which causes it to hang. Any ideas how to do this?

See https://github.com/abbradar/nixpkgs/commit/b98d16a839e0bcebc50f84608f2ab29994df39f4 for the actual test, you would also need https://github.com/abbradar/nixpkgs/commit/d7adc7375c559c42a0d7f6e63a5cefac23869aaf to make it work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8005
