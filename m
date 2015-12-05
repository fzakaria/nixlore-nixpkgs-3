From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pokerth: init at 1.1.1
Date: Sat, 05 Dec 2015 18:38:30 +0000
Message-ID: <11482.c162233730@nixpkgs.nixlore.dev>
In-Reply-To: <11482@nixpkgs.nixlore.dev>
References: <11482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11482#issuecomment-162233730
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Hm, I did that now put it still tells me it cannot find them:

```
Project ERROR: Unable to find boost libraries in PREFIX=/nix/store/dan1jq9q0k9xwyjxpsdpv1kvjgqz67rx-pokerth-1.1.1
```

Actually, this error message looks fishy to me. Why would it search in the store path for pokerth itself?
