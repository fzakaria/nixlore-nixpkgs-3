From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 09:48:46 +0000
Message-ID: <602827.c7836732300@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7836732300
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's fine to package this as simply `quill-log` despite this not being the latest version, since there will only be a single depender that needs this version. If we add more dependers in the future that require more recent versions we can revisit, but I think I'd prefer the simplicity of a single version packaged until then.

@r-burns 
Hi, thanks very much for the review. Did I understand correctly that you would like me to not add this new package and instead update (downgrade) the current quill-log to version 10? I wasn't sure because you approved these changes already.
