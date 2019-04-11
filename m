From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unity3d: 2017.4.10f1 -> 2018.3.0f2
Date: Thu, 11 Apr 2019 13:18:02 +0000
Message-ID: <57201.r225527776@nixpkgs.nixlore.dev>
In-Reply-To: <57201@nixpkgs.nixlore.dev>
References: <57201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57201#pullrequestreview-225527776
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to the team! Please reorder your commits (currently the first commit fails to evaluate since you added yourself to the maintainer list of the package before declaring yourself as a maintainer). Also split the update commit into two, one adding yourself to the maintainer list and one updating the package. The resulting commits should be:

1. `maintainers: add tesq0`
2. `unity3d: add tesq0 to the maintainers`
3. `unity3d: 2017.4.10f1 -> 2018.3.0f2`
