From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant failing to build on 19.03
Date: Thu, 15 Aug 2019 11:08:00 +0000
Message-ID: <66674.c521605203@nixpkgs.nixlore.dev>
In-Reply-To: <66674@nixpkgs.nixlore.dev>
References: <66674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66674#issuecomment-521605203
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to https://github.com/NixOS/nixpkgs/issues/66510, but a bisect suggests this was introduced by 931146ae9e48bb7aa85f359cd1f137437fb4af07, not a libyaml thing
