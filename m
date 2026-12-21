From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: Correct desktop item name and startupWMClass
Date: Mon, 21 Dec 2026 16:09:10 +0000
Message-ID: <583488.c7918437655@nixpkgs.nixlore.dev>
In-Reply-To: <583488@nixpkgs.nixlore.dev>
References: <583488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583488#issuecomment-7918437655
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appName was fixed a while ago. startupWMClass and mimeTypes were fixed on https://github.com/NixOS/nixpkgs/pull/589125

so only the name thing is pending, but we need https://github.com/pingdotgg/t3code/pull/31405 for that to happen

so, I'm leaning towards closing this, unless @andersk do you make this PR a draft in the meantime to keep tracking it? 
i'm looking at the upstream PR anyways, so I will still keep an eye if closed
