From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Tue, 07 Jul 2020 02:03:24 +0000
Message-ID: <84150.r443512941@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#pullrequestreview-443512941
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't think of a way to improve this. I would like to prevent the python interpreter from getting propagated.
cc @FRidh 

otherwise, the app seems to work, and the gui launches fine
```
https://github.com/NixOS/nixpkgs/pull/84150
1 package built:
mirage-im
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
