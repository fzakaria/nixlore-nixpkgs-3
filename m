From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: split with fhs wrapped version
Date: Fri, 18 Dec 2026 22:25:49 +0000
Message-ID: <604321.c7855057439@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321#issuecomment-7855057439
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218222549.CPXquTYSIHAeuyc8juguitFaxRCTejFkpXSJLWCux-8@z>

That makes sense, personally I would make kombucha overridable instead so its version can be managed declaratively with an overlay and make an update script for it as well, but we can also have a separate fhs version similarly to vscode
