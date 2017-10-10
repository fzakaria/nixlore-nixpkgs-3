From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewall, add source (-s) and destination (-d) options in allowedTCPPorts
Date: Tue, 10 Oct 2017 20:13:35 +0000
Message-ID: <30298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30298
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Is it possible that `networking.firewall.allowedTCPPorts` looks like:

```nix
networking.firewall.allowedTCPPorts = [ { src = "192.168.3.1"; port = 22; } 
                       { src = "0.0.0.0"; dest = "0.0.0.0"; port = 64022; } ]
 ```

with src and dst default value as 0.0.0.0 ?

regards

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30298
