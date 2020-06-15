From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.21.1 -> 1.22.1
Date: Mon, 15 Jun 2020 06:47:37 +0000
Message-ID: <88196.c643937336@nixpkgs.nixlore.dev>
In-Reply-To: <88196@nixpkgs.nixlore.dev>
References: <88196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88196#issuecomment-643937336
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR failed to add new dependencies for netdata. Registering the agent to netdata cloud fails with

```
This agent was built without the dependencies for Cloud and cannot be claimed
```

I'm not sure I'll have any time to look into that soon, so if anyone wants to fix this.
