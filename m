From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add transmisson_gtk to all-packages.
Date: Fri, 04 Oct 2013 17:21:19 +0000
Message-ID: <1042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1042
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

currently we can not compile transmission with gtk support due dependency
issues. I think there should be a name for the last working gtk version so
I created a new transmission_gtk which should link to the last working transmission
with gtk support.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1042
base-commit: e5ebb59e1d4cff48d799bfa89aef0d69a7344c55
