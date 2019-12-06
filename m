From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: bundle the webui assets and build the new React UI
Date: Fri, 06 Dec 2019 12:16:05 +0000
Message-ID: <74987.c562549601@nixpkgs.nixlore.dev>
In-Reply-To: <74987@nixpkgs.nixlore.dev>
References: <74987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74987#issuecomment-562549601
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For vault, we package the upstream binary of the WebUI instead. Alternatively, we could use one of those tools to parse the lockfile, but that will take IFD.
