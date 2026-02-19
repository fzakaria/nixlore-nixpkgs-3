From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 19 Feb 2026 14:11:27 +0000
Message-ID: <475318.c3927549986@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3927549986
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260219141127.jtQb-fx5nguLZ5cObmE4YJw_bs8nLQOkERAvXAXAgiU@z>

Closing the loop on this conversation, my issue was due to me only using `buildMozillaMach` and forgoing the associated `wrapFirefox` wrapper, which as it turns out is responsible for providing the needed libraries. Incidentally, it also fixes the media codec issues I was experiencing.
