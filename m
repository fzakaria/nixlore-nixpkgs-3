From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pam: Support Google Authenticator for OTPs
Date: Thu, 19 Jan 2017 18:45:01 +0000
Message-ID: <21930.c273861846@nixpkgs.nixlore.dev>
In-Reply-To: <21930@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930#issuecomment-273861846
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My most immediate concern is locking out local logins, so restricting to just SSH might be best. How do you feel about not adding a global option for now, to avoid confusion?

I'll approve it with that change, but someone else with merge rights will need to accept it into `master.`
