From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Fri, 30 Oct 2026 17:14:59 +0000
Message-ID: <555921.c6528807208@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#issuecomment-6528807208
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030171459.ZyBTK66UkfPhR2nxiTYx9zQuRMqWFNAybvsRD1d4uFg@z>

Both PRs were merged into upstream as of 0.1.3. Github SSO for T3 Connect should with this PR, although I'm still not sure if you need to remove the `if(!app.isPackaged) return;` line on the file where the changes were made.
