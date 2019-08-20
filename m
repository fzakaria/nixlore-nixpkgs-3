From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security.framework fails to access keychain on Darwin
Date: Tue, 20 Aug 2019 17:41:15 +0000
Message-ID: <15889.c523120369@nixpkgs.nixlore.dev>
In-Reply-To: <15889@nixpkgs.nixlore.dev>
References: <15889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15889#issuecomment-523120369
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much from my side. #38624 could be a potential fix but it cannot be implemented due to private key management issue. With Apple getting more and more restrictive I'm not sure if there's any way around this except linking against system `Security.framework`.
