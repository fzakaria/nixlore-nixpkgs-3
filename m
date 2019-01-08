From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Tue, 08 Jan 2019 12:57:24 +0000
Message-ID: <28425.c452288880@nixpkgs.nixlore.dev>
In-Reply-To: <28425@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#issuecomment-452288880
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I see. Basically I wanted to know if there are known problems with user namespaces enabled.

I wonder if the feature is stable enough or if it's useful to assign it a dedicated configuration value like `containers.<name>.enableUserNamespaces`.
