From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench complains about missing org.freedesktop.secrets service
Date: Thu, 18 Apr 2019 12:45:21 +0000
Message-ID: <59833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59833
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to come back and elaborate on this later but a workaround seems to be to also get gnome3.gnome-keyring and run the daemon (in the foreground?) with `-s -f`. 

Unrelated issue?: later when actually trying to connect to a MariaDB 10 the whole thing segfaults for me. A further possible workaround seems to be to try using something like dbeaver or squirrel-sql.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59833
