From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Fri, 05 Jan 2018 12:43:17 +0000
Message-ID: <31410.c355546232@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-355546232
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I succesfully ported the `break and fix node` test. 

However, the `replace crashed node` doesn't work. Anyways, reading https://cassandra.apache.org/doc/latest/operating/topo_changes.html it is not clear at all to me how the original test could pass on Cassandra 3.11. For now, the test is commented out.
  
EDIT: My bad, I didn't see the extra replacement parameters passed to the node.
