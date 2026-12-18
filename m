From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 06:37:08 +0000
Message-ID: <602827.r6405846881@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#pullrequestreview-6405846881
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's fine to package this as simply `quill-log` despite this not being the latest version, since there will only be a single depender that needs this version. If we add more dependers in the future that require more recent versions we can revisit, but I think I'd prefer the simplicity of a single version packaged until then.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
