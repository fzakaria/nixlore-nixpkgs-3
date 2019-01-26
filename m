From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Sat, 26 Jan 2019 16:43:11 +0000
Message-ID: <54443.c457845620@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-457845620
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Hi! Like this:  
``` 
textlint \
--rule write-good \
--rule no-start-duplicated-conjunction \
--rule max-comma \
--rule terminology \
--rule period-in-list-item \
--rule period-in-list-item \
--rule unexpanded-acronym \
--rule abbr-within-parentheses \
--rule alex \
--rule common-misspellings \
--rule en-max-word-count \
--rule diacritics \
--rule stop-words \
file_to_check
```
