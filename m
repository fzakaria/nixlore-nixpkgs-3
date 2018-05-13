From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Sun, 13 May 2018 13:06:50 +0000
Message-ID: <40399.c388625527@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-388625527
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yes I assume it will be supported by DataDog for a while because v6 still lacks features that v5 has ([changes](https://github.com/DataDog/datadog-agent/blob/master/docs/agent/changes.md), [missing_features](https://github.com/DataDog/datadog-agent/blob/master/docs/agent/missing_features.md)). Also users might need time to update any custom Python check scripts that they have. 
*Edit:* I have sent this question to DataDog support
