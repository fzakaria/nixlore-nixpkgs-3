From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Tue, 17 Dec 2019 17:46:30 +0000
Message-ID: <73262.c566672571@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-566672571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I don't think the cli argument is necessary, could order the sdks and runtimes first by sdk, then by version, then just choose the first one.
