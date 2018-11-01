From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible: Update to latest supported releases
Date: Thu, 01 Nov 2018 21:55:02 +0000
Message-ID: <48082.c435200504@nixpkgs.nixlore.dev>
In-Reply-To: <48082@nixpkgs.nixlore.dev>
References: <48082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48082#issuecomment-435200504
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(only known users can invoke the bot)

Could you please split each updates in its own commit?
`ansible_2_5: 2.5.2 -> 2.5.11`
`ansible_2_6: 2.6.2 -> 2.6.7`
`ansible_2_7: init at 2.7.1` in which you also do `ansible2 = ansible_2_7`
`ansible_2_4: remove`

Also for the removal of v2.4 : it needs to be documented in the release notes for 19.03
If you want the updates to be merged faster then maybe take v2.4 removal to a separate PR entirely
