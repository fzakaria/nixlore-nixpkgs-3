From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Sun, 07 Oct 2018 18:45:19 +0000
Message-ID: <47067.c427676720@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-427676720
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) If I read correctly, this PR updates `plan9port`, works on as many platforms as the previous version of `plan9port` did, and fails with the same error as the previous `plan9port` did on other platforms. If so, maybe we can merge that and open an issue / another PR to solve the remaining issues? :)

@GrahamcOfBorg build plan9port

@bbarker If I read correctly, the change to the BUGGERED line in https://github.com/NixOS/nixpkgs/pull/47067/files#diff-9ed5354c1be372c549bf762e4b21f484 is now a no-op, and this patch could thus be simplified? :)
