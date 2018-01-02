From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Do not force numpy support from 1.65
Date: Tue, 02 Jan 2018 23:26:47 +0000
Message-ID: <33359.r86270603@nixpkgs.nixlore.dev>
In-Reply-To: <33359@nixpkgs.nixlore.dev>
References: <33359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33359#pullrequestreview-86270603
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of doing a mass rebuild, we can just change the fallback value like so. I think that would be better?
