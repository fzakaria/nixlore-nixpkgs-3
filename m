From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.13.1 -> 2.14.0
Date: Wed, 13 Nov 2019 19:57:27 +0000
Message-ID: <73339.c553575572@nixpkgs.nixlore.dev>
In-Reply-To: <73339@nixpkgs.nixlore.dev>
References: <73339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73339#issuecomment-553575572
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do they want to send data to opencensus.io anyway?

I don't think that's what they're doing; opencensus is the tracing and metrics library that prometheus is using.  It's just another OSS project.
