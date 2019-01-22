From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Tue, 22 Jan 2019 20:47:18 +0000
Message-ID: <51044.c456557220@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-456557220
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18.09 you need to override `nextcloud-client-unwrapped`. It seems as we didn't backport the latest commit which removed the wrapper (again).

I'll check tomorrow if there's a need to backport the most recent patches ok? :)
