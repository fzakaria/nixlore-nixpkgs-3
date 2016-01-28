From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: journalctl accessing container logs
Date: Thu, 28 Jan 2016 21:11:57 +0000
Message-ID: <12658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12658
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this is possible (either as a nix or a systemctl feature): I would like to look at the logs of a service within a container, from the host. For instance, I have a container 'foo' that is running apache, I would like to query logs from foo for the httpd.service.

I can do this by using nixos-container root-login foo; journalctl -u httpd.service; but it would be nice to run queries from the host. I asked in IRC and no one there knew if it were possible.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12658
