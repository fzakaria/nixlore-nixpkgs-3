From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-screenshot-tool: fix conceal text
Date: Mon, 04 Mar 2019 18:43:40 +0000
Message-ID: <56552.c469370681@nixpkgs.nixlore.dev>
In-Reply-To: <56552@nixpkgs.nixlore.dev>
References: <56552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56552#issuecomment-469370681
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fork might have some extra modifications, though.

Also using it in screenshot app is probably a security issue – the redacting seems to be reversible with a dictionary https://github.com/christiannaths/Redacted-Font/issues/27
