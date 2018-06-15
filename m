From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with CMake 3.11
Date: Fri, 15 Jun 2018 16:00:34 +0000
Message-ID: <41944.c397666567@nixpkgs.nixlore.dev>
In-Reply-To: <41944@nixpkgs.nixlore.dev>
References: <41944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41944#issuecomment-397666567
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, libktorrent does build successfully with recent master 54ea1cd58aefde76f7ab2f63e955b9c622c70d1f on my machine. However, ktorrent is now broken again after the Qt update from 5.10 to 5.11. Added a new PR: #42071.
