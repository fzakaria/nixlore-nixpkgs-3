From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.2.1 -> 3.2.2
Date: Thu, 05 Mar 2020 12:40:09 +0000
Message-ID: <81770.c595208465@nixpkgs.nixlore.dev>
In-Reply-To: <81770@nixpkgs.nixlore.dev>
References: <81770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81770#issuecomment-595208465
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 This release fixes the Dashboard conversion issue we talked about a while back (which I still owe you the release note PR).
If we include this in 20.03 I believe we can skip the warning in the release notes as the upgrade now is "safe".
