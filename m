From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 11:27:42 +0000
Message-ID: <66318.r272507179@nixpkgs.nixlore.dev>
In-Reply-To: <66318@nixpkgs.nixlore.dev>
References: <66318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66318#pullrequestreview-272507179
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove the custom `wrapProgram` call and supply the same arguments to
`qtWrapperArgs`.
