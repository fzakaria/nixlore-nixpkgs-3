From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 0.34.0 -> 0.40.0
Date: Thu, 23 Jan 2020 21:45:00 +0000
Message-ID: <78281.r347629144@nixpkgs.nixlore.dev>
In-Reply-To: <78281@nixpkgs.nixlore.dev>
References: <78281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78281#pullrequestreview-347629144
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

until moto releases a compatible release, we cannot bump boto3 as this will break >150 packages. https://pypi.org/project/moto/
