From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] services.nextcloud: add port option
Date: Fri, 05 Oct 2018 14:57:53 +0000
Message-ID: <47919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47919
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
i'd rather have all services run on different ports and then add a single nginx in-front of those.

works for me, but there is probably a nicer way. any hints are welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47919
base-commit: 730dac1d7bccd4f4d540c780fc94133807757493
