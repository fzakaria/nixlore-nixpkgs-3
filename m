From: "victoredwardocallaghan" <victoredwardocallaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help2man seems to be broken
Date: Thu, 29 Jan 2015 11:18:04 +0000
Message-ID: <5988.c72008641@nixpkgs.nixlore.dev>
In-Reply-To: <5988@nixpkgs.nixlore.dev>
References: <5988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5988#issuecomment-72008641
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pSub, the issue of help2man still remains. I just worked around the issue in 6043 by doing
sed -i 's/ --no-info/ --no-info --no-discard-stderr/' host/utilities/bladeRF-cli/CMakeLists.txt
