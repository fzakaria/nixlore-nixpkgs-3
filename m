From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow custom tags to be set for datadog monitoring
Date: Tue, 30 Jun 2015 04:07:33 +0000
Message-ID: <8159.c116945106@nixpkgs.nixlore.dev>
In-Reply-To: <8159@nixpkgs.nixlore.dev>
References: <8159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8159#issuecomment-116945106
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin the difference is with a default of `null` no `tags:` line is added to datadog.conf (and we have previously seen issues with datadog.conf with an empty `tags:` line). HTH.
