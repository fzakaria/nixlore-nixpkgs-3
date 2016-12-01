From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no support for fast user switching or multiple active gui logins
Date: Thu, 01 Dec 2016 13:13:03 +0000
Message-ID: <20833.c264170091@nixpkgs.nixlore.dev>
In-Reply-To: <20833@nixpkgs.nixlore.dev>
References: <20833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20833#issuecomment-264170091
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast user switching works fine with KDE 4 (kdm). For KDE 5 (sddm), you need 69bea26ea9a6ec97927f45bea78f2148325c2cd9 which is in master but not release-16.09.
