From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: add direnv as service dependency
Date: Tue, 14 Apr 2020 23:33:42 +0000
Message-ID: <85144.c613732037@nixpkgs.nixlore.dev>
In-Reply-To: <85144@nixpkgs.nixlore.dev>
References: <85144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85144#issuecomment-613732037
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary use-case of lorri is usage with `direnv`, so it makes sense to add it. However, since direnv requires additional setup (which I didn’t think about), it’s probably best to make users explicitely set it up.
