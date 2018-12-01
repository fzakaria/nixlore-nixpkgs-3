From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scitools: init at 0.9.0
Date: Sat, 01 Dec 2018 02:41:09 +0000
Message-ID: <29059.c443392851@nixpkgs.nixlore.dev>
In-Reply-To: <29059@nixpkgs.nixlore.dev>
References: <29059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29059#issuecomment-443392851
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamtrott Are you still interested in implementing this? Before this is merged you would need to address remaining issues like using `propagatedBuildInputs` for `matplotlib` and setting `disabled = !isPy27` and do a rebase.
