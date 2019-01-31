From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: 0.7.4.1 -> 0.7.4.2
Date: Thu, 31 Jan 2019 16:31:43 +0000
Message-ID: <54997.c459410919@nixpkgs.nixlore.dev>
In-Reply-To: <54997@nixpkgs.nixlore.dev>
References: <54997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54997#issuecomment-459410919
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! There was discussion of possibly a setupHook for the mimeinfo.cache problem but this fixes the immediate problem and is simple to adjust (and harmless if we forget) should the setupHook approach be implemented in the future.
