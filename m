From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3/nautilus cannot browse smb:// paths
Date: Mon, 09 Jun 2014 21:08:10 +0000
Message-ID: <2880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2880
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to access a smb:// (or cifs://) path in nautilus yields `Sorry, could not display all the contents of “win7 (smb)”: The specified location is not supported`.

Another way to test this is to click "Connect to Server", and after typing "smb:", the dialog will say `The file server type is not recognized.`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2880
