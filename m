From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus, ekg-prometheus-adapter: Remove from broken-packages
Date: Sun, 13 Oct 2019 23:39:30 +0000
Message-ID: <71100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71100
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Prometheus and ekg-prometheus-adapter were fixed in PR:
  https://github.com/NixOS/nixpkgs/pull/70956 but I forgot to remove them from the list of broken-packages.

###### Things done
- Removed prometheus and ekg-prometheus-adapter from list of broken-packages.

###### Notify maintainers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71100
base-commit: 33366cce1474da1fa9140ddf4aca7db5493ba042
