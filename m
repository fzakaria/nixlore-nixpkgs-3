From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anomaly-hex: 3.4.0 -> 3.9.1
Date: Sat, 19 Dec 2026 17:17:59 +0000
Message-ID: <595970.c7871331343@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#issuecomment-7871331343
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219171759.Bfkt2zX8XZOUc-Hr8CsbAX35o3jLekoduHRLtlvv2l8@z>

This is a flaky upstream test. We could skip it `"--skip=local_api::text_processing::tests::a_malformed_request_is_invalid"` or keep as is 🤔 
Claiming it's flaky, as I didn't encounter this issue once locally...
