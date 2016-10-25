From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opa: update
Date: Tue, 25 Oct 2016 16:09:23 +0000
Message-ID: <19806.c256081612@nixpkgs.nixlore.dev>
In-Reply-To: <19806@nixpkgs.nixlore.dev>
References: <19806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19806#issuecomment-256081612
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. It appears that the (recently updated) `zarith` package would not build when `/usr/bin/env` is not available. I’ve just added a commit that should address this issue.
