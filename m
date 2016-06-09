From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postfix: Add an option to enable Submission
Date: Thu, 09 Jun 2016 14:25:06 +0000
Message-ID: <16082.c224910744@nixpkgs.nixlore.dev>
In-Reply-To: <16082@nixpkgs.nixlore.dev>
References: <16082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16082#issuecomment-224910744
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I guess you are right. I think a nice solution would be a setting submissionOptions that is a list of strings rather than hardcoded defaults and an extraOptions setting. I will look into this tomorrow :)
