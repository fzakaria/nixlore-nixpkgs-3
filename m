From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Thu, 31 Oct 2019 07:36:08 +0000
Message-ID: <72353.r309688265@nixpkgs.nixlore.dev>
In-Reply-To: <72353@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#pullrequestreview-309688265
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see you declaring the pyqtgraph package in the propagated build inputs....

python packages should go into propagatedBuildInputs
