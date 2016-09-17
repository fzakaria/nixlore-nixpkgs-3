From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb service: Add test case and fix default storage engine on i686
Date: Sat, 17 Sep 2016 09:52:06 +0000
Message-ID: <18622.c247760424@nixpkgs.nixlore.dev>
In-Reply-To: <18622@nixpkgs.nixlore.dev>
References: <18622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18622#issuecomment-247760424
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes I updated the test case `extraConfig` to YAML format, which makes this PR contingent on the merging of #18574 -- so whether this is suitable for 16.09 depends upon whether #18574 is going into 16.09.
