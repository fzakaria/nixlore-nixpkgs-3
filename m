From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 13:46:30 +0000
Message-ID: <26622.c309030201@nixpkgs.nixlore.dev>
In-Reply-To: <26622@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#issuecomment-309030201
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer having the option of installing things in my profile. I don't think you need to remove that feature to get what you want. When ASPELL_CONF is set in the pure wrapper, the impure wrapper automatically disables profile traversal. (You can also unset NIX_PROFILES in the pure wrapper just to be sure.)
