From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Wed, 19 Oct 2016 09:19:10 +0000
Message-ID: <19626.c254759658@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#issuecomment-254759658
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are not available for Python 3. Therefore, any package that depends on this one should use Python 2.
- `gyp` (see also https://codereview.chromium.org/1454433002/)
- `pygame` (although the 1.9.2 alpha with patching could be made to work)
- `pygtk`
